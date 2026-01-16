import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import '../bird_game.dart';
import 'bird.dart';
import 'package:flame_audio/flame_audio.dart';

class Food extends SpriteComponent
    with CollisionCallbacks, HasGameRef<BirdGame> {
  Food() : super(size: Vector2(30, 30), position: Vector2(600, 150));

  @override
  Future<void> onLoad() async {
    sprite = Sprite(gameRef.images.fromCache('food.png'));
    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    position.x -= gameRef.speed * dt;
    if (position.x < -size.x) removeFromParent();
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);
    if (other is Bird) {
      other.health = (other.health + 10).clamp(0, other.maxHealth);
      gameRef.points += 50;
      FlameAudio.play('reward.wav');
      removeFromParent();
    }
  }
}
