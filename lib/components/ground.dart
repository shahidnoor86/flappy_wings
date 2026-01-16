import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flappy_wings/bird_game.dart';
import 'package:flappy_wings/constants.dart';

class Ground extends SpriteComponent
    with HasGameRef<FlappyBirdGame>, CollisionCallbacks {
  // Initialize
  Ground() : super();

  @override
  Future<void> onLoad() async {
    // Set size and position
    size = Vector2(2 * gameRef.size.x, groundHeight);
    position = Vector2(0, gameRef.size.y - groundHeight);

    // Load ground sprite image
    sprite = await Sprite.load("ground.png");

    // Add a collision box
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    // Move ground to left
    position.x -= groundScrollingSpeed * dt;

    // Reset ground if it goes of screen for infinite scroll
    // If half of ground has been passed, reset it
    if (position.x + size.x / 2 <= 0) {
      position.x = 0;
    }
  }
}
