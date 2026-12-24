// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_backfill_all_salesforce_excluded_objects_object.dart';

class const StreamBackfillAllSalesforceExcludedObjects({
  /// Salesforce objects in Salesforce Org.
  /// Structure is documented below.
  required final pulumi.Input<
    List<StreamBackfillAllSalesforceExcludedObjectsObject>
  >
  objects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objects':
          pulumi.Input.mapInputValue<
            List<StreamBackfillAllSalesforceExcludedObjectsObject>,
            List<Map<String, dynamic>>
          >(
            objects,
            (value) =>
                pulumi.Input.encodeList<
                  StreamBackfillAllSalesforceExcludedObjectsObject,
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
          StreamBackfillAllSalesforceExcludedObjectsObject.fromMap,
        ),
      ),
    );
  }
}
