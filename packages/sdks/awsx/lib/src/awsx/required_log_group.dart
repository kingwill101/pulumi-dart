// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'existing_log_group.dart';
import 'log_group.dart';

/// Log group with default setup.
class const RequiredLogGroup({
  /// Arguments to use instead of the default values during creation.
  final pulumi.Input<LogGroup?>? args,

  /// Identity of an existing log group to use. Cannot be used in combination with `args` or `opts`.
  final pulumi.Input<ExistingLogGroup?>? existing,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args':
          ?pulumi.Input.mapOptionalInputValue<LogGroup, Map<String, dynamic>>(
            args,
            (value) => value.toMap(),
          ),
      'existing':
          ?pulumi.Input.mapOptionalInputValue<
            ExistingLogGroup,
            Map<String, dynamic>
          >(existing, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalObjectInput(map['args'], LogGroup.fromMap),
      existing: pulumi.decodeOptionalObjectInput(
        map['existing'],
        ExistingLogGroup.fromMap,
      ),
    );
  }
}
