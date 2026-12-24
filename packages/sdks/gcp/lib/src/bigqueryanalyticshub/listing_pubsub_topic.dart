// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListingPubsubTopic({
  /// Region hint on where the data might be published. Data affinity regions are modifiable.
  /// See https://cloud.google.com/about/locations for full listing of possible Cloud regions.
  final pulumi.Input<List<String>?>? dataAffinityRegions,

  /// Resource name of the Pub/Sub topic source for this listing. e.g. projects/myproject/topics/topicId
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataAffinityRegions': ?dataAffinityRegions,
      'topic': topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataAffinityRegions: pulumi.decodeOptionalInput(
        map['dataAffinityRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
    );
  }
}
