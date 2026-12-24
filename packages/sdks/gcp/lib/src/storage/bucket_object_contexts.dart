// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_object_contexts_custom.dart';

class const BucketObjectContexts({
  /// A list of custom context key-value pairs.
  required final pulumi.Input<List<BucketObjectContextsCustom>> customs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customs':
          pulumi.Input.mapInputValue<
            List<BucketObjectContextsCustom>,
            List<Map<String, dynamic>>
          >(
            customs,
            (value) =>
                pulumi.Input.encodeList<
                  BucketObjectContextsCustom,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customs: pulumi.decodeInput(
        map['customs'],
        (value) =>
            pulumi.decodeObjectList(value, BucketObjectContextsCustom.fromMap),
      ),
    );
  }
}
