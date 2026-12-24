// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bucket_object_content_context_custom.dart';

class const GetBucketObjectContentContext({
  /// A list of custom context key-value pairs.
  required final pulumi.Input<List<GetBucketObjectContentContextCustom>>
  customs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customs':
          pulumi.Input.mapInputValue<
            List<GetBucketObjectContentContextCustom>,
            List<Map<String, dynamic>>
          >(
            customs,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketObjectContentContextCustom,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customs: pulumi.decodeInput(
        map['customs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketObjectContentContextCustom.fromMap,
        ),
      ),
    );
  }
}
