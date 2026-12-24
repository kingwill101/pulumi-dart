// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_objectv2_override_provider_default_tags.dart';

class const BucketObjectv2OverrideProvider({
  /// Override the provider `defaultTags` configuration block. See `defaultTags` Block below for more details.
  final pulumi.Input<BucketObjectv2OverrideProviderDefaultTags?>? defaultTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultTags':
          ?pulumi.Input.mapOptionalInputValue<
            BucketObjectv2OverrideProviderDefaultTags,
            Map<String, dynamic>
          >(defaultTags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultTags: pulumi.decodeOptionalObjectInput(
        map['defaultTags'],
        BucketObjectv2OverrideProviderDefaultTags.fromMap,
      ),
    );
  }
}
