import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import '../bird_game.dart';
import 'bird.dart';
import 'package:flame_audio/flame_audio.dart';

class Obstacle extends SpriteComponent
    with CollisionCallbacks, HasGameRef<BirdGame> {
  Obstacle() : super(size: Vector2(50, 100), position: Vector2(600, 100));

  @override
  Future<void> onLoad() async {
    sprite = Sprite(gameRef.images.fromCache('obstacle.png'));
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.x -= gameRef.speed * dt;
    if (position.x < -size.x) removeFromParent();
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);
    if (other is Bird) {
      other.health -= 15;
      gameRef.points -= 20;
      FlameAudio.play('hit.wav');
      removeFromParent();
    }
  }
}
