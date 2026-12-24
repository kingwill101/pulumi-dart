// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'process_name_filter.dart';

/// DependencyProcessFilter model
class const DependencyProcessFilter({
  /// Process name filter
  final pulumi.Input<ProcessNameFilter?>? processNameFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'processNameFilter':
          ?pulumi.Input.mapOptionalInputValue<
            ProcessNameFilter,
            Map<String, dynamic>
          >(processNameFilter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      processNameFilter: pulumi.decodeOptionalObjectInput(
        map['processNameFilter'],
        ProcessNameFilter.fromMap,
      ),
    );
  }
}
