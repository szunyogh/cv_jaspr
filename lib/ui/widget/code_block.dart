import 'package:cv_jaspr/core/links.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

final _token = RegExp(
  r"(//[^\n]*)|('(?:[^'\\\n]|\\.)*')|(\b\d+\b)|(\b[A-Za-z_]\w*\b)",
);

final _keywords = {'class', 'static', 'const', 'final', 'void'};

final _linkPattern = RegExp(codeLinks.keys.map(RegExp.escape).join('|'));

class CodeBlock extends StatelessComponent {
  const CodeBlock(this.source);

  final String source;

  @override
  Component build(BuildContext context) {
    final out = _highlight(source);

    return pre(out);
  }

  List<Component> _highlight(String src) {
    final out = <Component>[];

    var last = 0;

    for (final m in _token.allMatches(src)) {
      if (m.start > last) out.add(.text(src.substring(last, m.start)));
      final t = m[0]!;

      if (m[1] != null) {
        out.add(_span('com', _linkify(t)));
      } else if (m[2] != null) {
        out.add(
          _span('str', [
            .text("'"),
            ..._linkify(t.substring(1, t.length - 1)),
            .text("'"),
          ]),
        );
      } else if (m[3] != null) {
        out.add(_span('num', [.text(t)]));
      } else {
        final isCall = m.end < src.length && src[m.end] == '(';
        out.add(_span(_identClass(t, isCall), [.text(t)]));
      }
      last = m.end;
    }

    if (last < src.length) out.add(.text(src.substring(last)));

    return out;
  }

  String _identClass(String word, bool isCall) {
    if (_keywords.contains(word)) return 'kw';
    if (word == 'int' || RegExp(r'^[A-Z]').hasMatch(word)) return 'typ';
    return isCall ? 'mth' : 'var';
  }

  Component _span(String cls, List<Component> children) => span(classes: cls, children);

  List<Component> _linkify(String text) {
    final out = <Component>[];
    var last = 0;

    for (final m in _linkPattern.allMatches(text)) {
      if (m.start > last) out.add(.text(text.substring(last, m.start)));
      final label = m[0]!;
      final url = codeLinks[label]!;
      final external = !(url.startsWith('mailto:') || url.startsWith('tel:'));

      out.add(
        a(
          href: url,
          attributes: external ? const {'target': '_blank', 'rel': 'noopener noreferrer'} : null,
          [.text(label)],
        ),
      );
      last = m.end;
    }

    if (last < text.length) out.add(.text(text.substring(last)));
    return out;
  }
}
