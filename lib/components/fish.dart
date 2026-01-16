import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import '../bird_game.dart';
import 'bird.dart';
import 'package:flame_audio/flame_audio.dart';

class Fish extends SpriteComponent
    with CollisionCallbacks, HasGameRef<BirdGame> {
  double jumpTimer = 0;

  Fish() : super(size: Vector2(40, 40), position: Vector2(600, 360));

  @override
  Future<void> onLoad() async {
    sprite = Sprite(gameRef.images.fromCache('fish.png'));
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    jumpTimer += dt;
    if (jumpTimer > 2) {
      position.y -= 120;
      jumpTimer = 0;
    }

    position.x -= gameRef.speed * dt;
    if (position.x < -size.x) removeFromParent();
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);
    if (other is Bird) {
      other.health = (other.health + 20).clamp(0, other.maxHealth);
      gameRef.points += 100;
      FlameAudio.play('reward.wav');
      removeFromParent();
    }
  }
}
