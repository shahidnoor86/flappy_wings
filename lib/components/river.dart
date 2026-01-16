import 'package:flame/components.dart';

class River extends SpriteComponent {
  River() : super(size: Vector2(800, 100), position: Vector2(0, 400));

  @override
  Future<void> onLoad() async {
    sprite = Sprite(gameRef.images.fromCache('river.png'));
  }
}
