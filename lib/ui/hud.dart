import 'package:flame/components.dart';
import '../bird_game.dart';

class Hud extends TextComponent with HasGameRef<BirdGame> {
  Hud() : super(position: Vector2(10, 10));

  @override
  void update(double dt) {
    text =
        '❤️ ${gameRef.bird.health.toInt()}  ⭐ ${gameRef.points}  '
        '📏 ${gameRef.distance.toInt()}  ⏱ ${gameRef.timeAlive.toInt()}';
  }
}
