import 'package:material_ui/material_ui.dart' hide ErrorWidgetBuilder;
import 'package:todo_flutter/src/base/base_state.dart';
import 'package:todo_flutter/src/bloc/list/list_bloc.dart';
import 'package:todo_flutter/src/bloc/list/list_state.dart';
import 'package:todo_flutter/src/net/entity/base_entity.dart';
import 'package:todo_flutter/src/ui/common_empty_widget.dart';
import 'package:todo_flutter/src/ui/widget/bloc_load_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:todo_flutter/todo_lib.dart';

typedef RefreshChild<T> = Widget Function(BuildContext context, List<T> list);

class CommonRefreshWidget<T> extends StatefulWidget {
  final ListBloc<T> bloc;
  final RefreshChild<T> child;
  final bool enablePullDown;
  final bool enablePullUp;
  final Widget? emptyWidget;
  final bool wantKeepAlive;
  final bool autoInit;
  final ValueChanged<BaseEntity?>? result;
  final ErrorWidgetBuilder? errorBuilder;

  const CommonRefreshWidget({
    required this.bloc,
    required this.child,
    this.emptyWidget,
    this.result,
    this.errorBuilder,
    this.enablePullDown = true,
    this.enablePullUp = true,
    this.wantKeepAlive = false,
    this.autoInit = true,
    Key? key,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() => _CommonRefreshWidgetState<T>();
}

class _CommonRefreshWidgetState<T> extends BaseState<CommonRefreshWidget<T>>
    with AutomaticKeepAliveClientMixin {
  @override
  void initState() {
    super.initState();
    if (widget.autoInit) {
      widget.bloc.init();
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BlocBuilder<ListBloc<T>, ListState<T>>(
      bloc: widget.bloc,
      builder: (BuildContext context, ListState<T> state) {
        widget.result?.call(state.entity);
        return BlocLoadWidget(
          loadBloc: widget.bloc.loadBloc,
          reload: () => widget.bloc.init(),
          errorBuilder: widget.errorBuilder,
          child: EasyRefresh(
            controller: widget.bloc.controller,
            header: MaterialHeader(
              color: Theme.of(context).primaryColor,
            ),
            footer: ClassicFooter(
              showMessage: false,

              /// 关闭自动加载
              infiniteOffset: null,
              dragText: TodoLib.delegate(context).easyDragText,
              armedText: TodoLib.delegate(context).easyArmedText,
              readyText: TodoLib.delegate(context).easyReadyText,
              processingText: TodoLib.delegate(context).easyProcessingText,
              processedText: TodoLib.delegate(context).easyProcessedText,
              noMoreText: TodoLib.delegate(context).easyNoMoreText,
              failedText: TodoLib.delegate(context).easyFailedText,
              messageText: TodoLib.delegate(context).easyMessageText,
            ),
            onRefresh:
                widget.enablePullDown ? () => widget.bloc.refresh() : null,
            onLoad: widget.enablePullUp ? () => widget.bloc.loadMore() : null,
            child: state.data.isEmpty
                ? _emptyView()
                : widget.child.call(context, state.data),
          ),
        );
      },
    );
  }

  Widget _emptyView() {
    return Center(
      child: widget.emptyWidget ?? const CommonEmptyWidget(),
    );
  }

  @override
  bool get wantKeepAlive => widget.wantKeepAlive;
}
