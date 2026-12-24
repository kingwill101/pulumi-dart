// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_routine_spec_argument_mode.dart';

/// Input or output argument of a function or stored procedure.
class const GoogleCloudDatacatalogV1RoutineSpecArgument({
  /// Specifies whether the argument is input or output.
  final pulumi.Input<GoogleCloudDatacatalogV1RoutineSpecArgumentMode?>? mode,

  /// The name of the argument. A return argument of a function might not have a name.
  final pulumi.Input<String?>? name,

  /// Type of the argument. The exact value depends on the source system and the language.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1RoutineSpecArgumentMode,
            String
          >(mode, (value) => value.wireValue),
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        GoogleCloudDatacatalogV1RoutineSpecArgumentMode.fromValue,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
