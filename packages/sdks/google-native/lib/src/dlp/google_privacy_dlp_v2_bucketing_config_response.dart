// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_bucket_response.dart';

/// Generalization function that buckets values based on ranges. The ranges and replacement values are dynamically provided by the user for custom behavior, such as 1-30 -&gt; LOW 31-65 -&gt; MEDIUM 66-100 -&gt; HIGH This can be used on data of type: number, long, string, timestamp. If the bound `Value` type differs from the type of data being transformed, we will first attempt converting the type of the data to be transformed to match the type of the bound before comparing. See https://cloud.google.com/dlp/docs/concepts-bucketing to learn more.
class const GooglePrivacyDlpV2BucketingConfigResponse({
  /// Set of buckets. Ranges must be non-overlapping.
  required final pulumi.Input<List<GooglePrivacyDlpV2BucketResponse>> buckets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buckets':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2BucketResponse>,
            List<Map<String, dynamic>>
          >(
            buckets,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2BucketResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buckets: pulumi.decodeInput(
        map['buckets'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2BucketResponse.fromMap,
        ),
      ),
    );
  }
}
