// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket.dart';
import 'existing_bucket.dart';

/// Bucket with default setup unless explicitly skipped.
class const DefaultBucket({
  /// Arguments to use instead of the default values during creation.
  final pulumi.Input<Bucket?>? args,

  /// Identity of an existing bucket to use. Cannot be used in combination with `args`.
  final pulumi.Input<ExistingBucket?>? existing,

  /// Skip creation of the bucket.
  final pulumi.Input<bool?>? skip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?pulumi.Input.mapOptionalInputValue<Bucket, Map<String, dynamic>>(
        args,
        (value) => value.toMap(),
      ),
      'existing':
          ?pulumi.Input.mapOptionalInputValue<
            ExistingBucket,
            Map<String, dynamic>
          >(existing, (value) => value.toMap()),
      'skip': ?skip,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalObjectInput(map['args'], Bucket.fromMap),
      existing: pulumi.decodeOptionalObjectInput(
        map['existing'],
        ExistingBucket.fromMap,
      ),
      skip: pulumi.decodeOptionalInput(map['skip'], pulumi.decodeBool),
    );
  }
}
