import 'dart:js_interop';

import 'package:universal_web/web.dart' as web;

extension type _RawMouseEvent(JSObject _) implements JSObject {
  external double get clientX;
  external double get clientY;
}

extension MouseEventCoords on web.MouseEvent {
  double get clientXDouble => _RawMouseEvent(this as JSObject).clientX;
  double get clientYDouble => _RawMouseEvent(this as JSObject).clientY;
}
