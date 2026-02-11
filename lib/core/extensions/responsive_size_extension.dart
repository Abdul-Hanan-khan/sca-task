import '../utills/size_config.dart';

extension ResponsiveSize on num {
  double get h => (this / 874) * SizeConfig.screenHeight;
  double get w=> (this / 402) * SizeConfig.screenWidth;
  double get sp => (this / 402) * SizeConfig.screenWidth;
  double get r => (this / 402) * SizeConfig.screenWidth;
}