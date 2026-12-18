import 'package:material_ui/material_ui.dart';
import 'package:todo_flutter/src/base/ui_adapter.dart';
import 'package:todo_flutter/src/base/ui_widget.dart';

/// createTime: 2021/9/17 on 17:45
/// desc:
///
/// @author azhon

abstract class BaseStatelessWidget extends StatelessWidget
    with UIAdapter, UIWidget {
  const BaseStatelessWidget({Key? key}) : super(key: key);
}
