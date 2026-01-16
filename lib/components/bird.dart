import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flappy_wings/bird_game.dart';
import 'package:flappy_wings/components/ground.dart';
import 'package:flappy_wings/components/pipe.dart';
import 'package:flappy_wings/constants.dart';

class Bird extends SpriteComponent with CollisionCallbacks {
  // Initialize Bird position and size
  Bird()
    : super(
        position: Vector2(birdStartX, birdStartY),
        size: Vector2(birdWidth, birdHeight),
      );

  // Physical world properties
  double velocity = 0;
  final double gravity = 800;
  final double jumpStrength = -300;

  // LOAD
  @override
  Future<void> onLoad() async {
    // load bird sprite image
    sprite = await Sprite.load("bird.png");

    // Add hit box
    add(RectangleHitbox());
  }

  // JUMP
  void flap() {
    velocity = jumpStrength;
  }

  // UPDATE
  @override
  void update(double dt) {
    // apply gravity
    velocity += gravity * dt;

    // update bird's position based on current velocity
    position.y += velocity * dt;
  }

  // COLLISION - With another object
  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);

    // Check if bird collides with ground
    if (other is Ground) {
      (parent as FlappyBirdGame).gameOver();
    }

    // Check if bird collides with the pipe
    if (other is Pipe) {
      (parent as FlappyBirdGame).gameOver();
    }
  }
}
