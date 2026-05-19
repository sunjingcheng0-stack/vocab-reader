import '../core/database/tables.dart';

class ExtensionModulesData {
  static final List<ExtensionModuleTableCompanion> modules = [
    ExtensionModuleTableCompanion(
      id: const Value('cs'),
      name: const Value('计算机专业英语'),
      description: const Value('编程、算法、网络、数据库等计算机核心术语'),
      icon: const Value('💻'),
      wordCount: const Value(0),
      articleCount: const Value(0),
    ),
    ExtensionModuleTableCompanion(
      id: const Value('law'),
      name: const Value('法学专业英语'),
      description: const Value('法律术语、合同、案例阅读'),
      icon: const Value('⚖️'),
      wordCount: const Value(0),
      articleCount: const Value(0),
    ),
    ExtensionModuleTableCompanion(
      id: const Value('bio'),
      name: const Value('生物专业英语'),
      description: const Value('细胞生物、遗传学、生态学专业词汇'),
      icon: const Value('🧬'),
      wordCount: const Value(0),
      articleCount: const Value(0),
    ),
  ];
}
