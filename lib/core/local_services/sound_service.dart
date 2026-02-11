
import 'package:audioplayers/audioplayers.dart';

class SoundService {
  static final AudioPlayer _player = AudioPlayer();

 static  playSound({required String sourcePath}) async {
   print("source path = "+sourcePath);
    await _player.play(AssetSource(sourcePath));
  }
}
