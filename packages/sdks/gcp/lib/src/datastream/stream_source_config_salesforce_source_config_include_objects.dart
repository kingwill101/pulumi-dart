// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_salesforce_source_config_include_objects_object.dart';

class const StreamSourceConfigSalesforceSourceConfigIncludeObjects({
  /// Salesforce objects in Salesforce Org.
  /// Structure is documented below.
  required final pulumi.Input<
    List<StreamSourceConfigSalesforceSourceConfigIncludeObjectsObject>
  >
  objects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objects':
          pulumi.Input.mapInputValue<
            List<StreamSourceConfigSalesforceSourceConfigIncludeObjectsObject>,
            List<Map<String, dynamic>>
          >(
            objects,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigSalesforceSourceConfigIncludeObjectsObject,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objects: pulumi.decodeInput(
        map['objects'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamSourceConfigSalesforceSourceConfigIncludeObjectsObject.fromMap,
        ),
      ),
    );
  }
}
