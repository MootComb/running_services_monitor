import 'package:flutter/material.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/models/linux_process_info.dart';
import 'suspicious_badge.dart';

class ProcessTreeNode extends StatefulWidget {
  final LinuxProcessInfo node;
  final Map<int, List<LinuxProcessInfo>> tree;
  final int depth;

  const ProcessTreeNode({super.key, required this.node, required this.tree, required this.depth});

  @override
  State<ProcessTreeNode> createState() => ProcessTreeNodeState();
}

class ProcessTreeNodeState extends State<ProcessTreeNode> {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    final children = widget.tree[widget.node.pid] ?? const <LinuxProcessInfo>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: children.isNotEmpty ? () => setState(() => expanded = !expanded) : null,
          child: Padding(
            padding: EdgeInsets.only(left: widget.depth * 16.0, top: 4, bottom: 4),
            child: Row(
              children: [
                if (children.isNotEmpty)
                  Icon(expanded ? Icons.expand_less : Icons.expand_more, size: 16)
                else
                  const SizedBox(width: 16),
                Expanded(child: Text('${widget.node.pid} ${widget.node.name}', style: AppStyles.bodyStyle)),
                if (widget.node.isSuspicious) SuspiciousBadge(reason: widget.node.suspiciousReason),
                if (widget.node.networkConnectionCount > 0) ...[
                  const SizedBox(width: 4),
                  Icon(Icons.wifi, size: 14, color: Colors.blue.shade400),
                ],
                const SizedBox(width: 4),
                Text('ppid=${widget.node.ppid}${widget.node.oomScoreAdj != null ? " oom=${widget.node.oomScoreAdj}" : ""}', style: AppStyles.captionStyle),
              ],
            ),
          ),
        ),
        if (expanded) ...children.map((c) => ProcessTreeNode(node: c, tree: widget.tree, depth: widget.depth + 1)),
      ],
    );
  }
}
