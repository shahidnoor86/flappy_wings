import 'package:flame/components.dart';

class Background extends SpriteComponent {
  // Initialize background position and size
  Background(Vector2 size) : super(size: size, position: Vector2(0, 0));

  @override
  Future<void> onLoad() async {
    // Load background sprite image
    sprite = await Sprite.load("background.png");
  }
}
