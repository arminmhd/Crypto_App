import 'package:crypto_app/core/enum/time_frame.dart';

extension TimeFrameX on TimeFrame {
  String get days {
    switch (this) {
      case TimeFrame.h1:
        return '1'; // نزدیک‌ترین (CoinGecko دقیق 1h نداره)
      case TimeFrame.h24:
        return '1';
      case TimeFrame.d7:
        return '7';
      case TimeFrame.d30:
        return '30';
      case TimeFrame.y1:
        return '365';
      case TimeFrame.all:
        return 'max';
    }
  }

  String get label {
    switch (this) {
      case TimeFrame.h1:
        return '1H';
      case TimeFrame.h24:
        return '24H';
      case TimeFrame.d7:
        return '7D';
      case TimeFrame.d30:
        return '30D';
      case TimeFrame.y1:
        return '1Y';
      case TimeFrame.all:
        return 'ALL';
    }
  }
}
