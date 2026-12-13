import 'package:universal_web/web.dart' as web;

extension MouseEventCoords on web.MouseEvent {
  double get clientXDouble => 0;
  double get clientYDouble => 0;
}
