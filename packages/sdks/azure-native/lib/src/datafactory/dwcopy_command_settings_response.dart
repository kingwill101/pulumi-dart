// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dwcopy_command_default_value_response.dart';

/// DW Copy Command settings.
class const DWCopyCommandSettingsResponse({
  /// Additional options directly passed to SQL DW in Copy Command. Type: key value pairs (value should be string type) (or Expression with resultType object). Example: "additionalOptions": { "MAXERRORS": "1000", "DATEFORMAT": "'ymd'" }
  final pulumi.Input<Map<String, String>?>? additionalOptions,

  /// Specifies the default values for each target column in SQL DW. The default values in the property overwrite the DEFAULT constraint set in the DB, and identity column cannot have a default value. Type: array of objects (or Expression with resultType array of objects).
  final pulumi.Input<List<DWCopyCommandDefaultValueResponse>?>? defaultValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalOptions': ?additionalOptions,
      'defaultValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<DWCopyCommandDefaultValueResponse>,
            List<Map<String, dynamic>>
          >(
            defaultValues,
            (value) =>
                pulumi.Input.encodeList<
                  DWCopyCommandDefaultValueResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalOptions: pulumi.decodeOptionalInput(
        map['additionalOptions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      defaultValues: pulumi.decodeOptionalInput(
        map['defaultValues'],
        (value) => pulumi.decodeObjectList(
          value,
          DWCopyCommandDefaultValueResponse.fromMap,
        ),
      ),
    );
  }
}
