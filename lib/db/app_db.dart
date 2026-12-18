import 'package:network_capture/generated/object_box/objectbox.g.dart';
import 'package:path_provider/path_provider.dart';

/// createTime: 2023/10/20 on 21:26
/// desc:
///
/// @author azhon
class AppDb {
  late Store _store;

  factory AppDb() => _getInstance();

  static AppDb get instance => _getInstance();
  static AppDb? _instance;

  static AppDb _getInstance() {
    _instance ??= AppDb._internal();
    return _instance!;
  }

  AppDb._internal();

  Future<bool> init() async {
    final directory = await getApplicationDocumentsDirectory();
    final path = '${directory.path}/networkCapture';
    _store = await openStore(maxDBSizeInKB: 1024 * 1024 * 10, directory: path);
    return true;
  }

  Store get store => _store;

  ///获取要操作的数据库 表
  Box<T> table<T>() {
    return _store.box<T>();
  }
}
