import 'package:cargo_3d_container/utils/web_storage.dart';
import 'package:cargo_3d_container/shared/boxes_cache.dart';

void initBoxesCache() {
  try {
    final stored = readBoxesFromStorage();
    if (stored != null && stored.isNotEmpty) {
      boxesJsonCache = stored;
    }
  } catch (_) {}
}
