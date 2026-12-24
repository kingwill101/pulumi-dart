// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Location of the source in an archive file in Cloud Storage.
class const StorageSourceResponse({
  /// Cloud Storage bucket containing the source (see [Bucket Name Requirements](https://cloud.google.com/storage/docs/bucket-naming#requirements)).
  required final pulumi.Input<String> bucket,

  /// Cloud Storage generation for the object. If the generation is omitted, the latest generation will be used.
  required final pulumi.Input<String> generation,

  /// Cloud Storage object containing the source. This object must be a zipped (`.zip`) or gzipped archive file (`.tar.gz`) containing source to build.
  required final pulumi.Input<String> object_,

  /// Optional. Option to specify the tool to fetch the source file for the build.
  required final pulumi.Input<String> sourceFetcher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'generation': generation,
      'object': object_,
      'sourceFetcher': sourceFetcher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      generation: pulumi.decodeInput(map['generation'], pulumi.decodeString),
      object_: pulumi.decodeInput(map['object'], pulumi.decodeString),
      sourceFetcher: pulumi.decodeInput(
        map['sourceFetcher'],
        pulumi.decodeString,
      ),
    );
  }
}
