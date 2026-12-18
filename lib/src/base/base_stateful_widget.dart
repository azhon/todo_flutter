import 'package:material_ui/material_ui.dart';
import 'package:todo_flutter/src/base/ui_adapter.dart';

/// createTime: 2021/9/17 on 21:22
/// desc:
///
/// @author azhon

abstract class BaseStatefulWidget extends StatefulWidget with UIAdapter {
  const BaseStatefulWidget({Key? key}) : super(key: key);
}
