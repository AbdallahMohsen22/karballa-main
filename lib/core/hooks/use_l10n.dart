import 'package:flutter_hooks/flutter_hooks.dart';

import '../../generated/l10n.dart';

S useL10n() {
  final context = useContext();
  return S.of(context);
}
