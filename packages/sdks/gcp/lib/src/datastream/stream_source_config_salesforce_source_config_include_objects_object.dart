// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_salesforce_source_config_include_objects_object_field.dart';

class const StreamSourceConfigSalesforceSourceConfigIncludeObjectsObject({
  /// Fields in the Salesforce object. When unspecified as part of include/exclude objects, includes/excludes everything/nothing.
  /// Structure is documented below.
  final pulumi.Input<
    List<StreamSourceConfigSalesforceSourceConfigIncludeObjectsObjectField>?
  >?
  fields,

  /// Name of object in Salesforce Org.
  final pulumi.Input<String?>? objectName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              StreamSourceConfigSalesforceSourceConfigIncludeObjectsObjectField
            >,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigSalesforceSourceConfigIncludeObjectsObjectField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'objectName': ?objectName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamSourceConfigSalesforceSourceConfigIncludeObjectsObjectField
              .fromMap,
        ),
      ),
      objectName: pulumi.decodeOptionalInput(
        map['objectName'],
        pulumi.decodeString,
      ),
    );
  }
}
