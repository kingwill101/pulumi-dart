// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InterconnectGroupConfiguredTopologyCapabilityIntendedCapabilityBlocker({
  /// (Output)
  /// The category of an unmet SLA requirement. The Intended
  /// SLA Blockers section below explains this field and how it relates to
  /// other fields in intendedCapabilityBlockers.
  final pulumi.Input<String?>? blockerType,

  /// (Output)
  /// The url of Google Cloud public documentation explaining
  /// this requirement. This is set for every type of requirement.
  final pulumi.Input<String?>? documentationLink,

  /// (Output)
  /// A human-readable explanation of this requirement and
  /// why it's not met. This is set for every type of requirement.
  final pulumi.Input<String?>? explanation,

  /// (Output)
  /// Facilities used to explain this blocker in more detail.
  /// Like physicalStructure.metros.facilities.facility, this is a numeric
  /// string like "5467".
  final pulumi.Input<List<String>?>? facilities,

  /// Interconnects in the InterconnectGroup. Keys are arbitrary user-specified
  /// strings. Users are encouraged, but not required, to use their preferred
  /// format for resource links as keys.
  /// Note that there are add-members and remove-members methods in gcloud.
  /// The size of this map is limited by an "Interconnects per group" quota.
  /// Structure is documented below.
  final pulumi.Input<List<String>?>? interconnects,

  /// (Output)
  /// Metros used to explain this blocker in more detail.
  /// These are three-letter lowercase strings like "iad". A blocker like
  /// INCOMPATIBLE_METROS will specify the problematic metros in this
  /// field.
  final pulumi.Input<List<String>?>? metros,

  /// (Output)
  /// Zones used to explain this blocker in more detail.
  /// Zone names are "zone1" and/or "zone2".
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockerType': ?blockerType,
      'documentationLink': ?documentationLink,
      'explanation': ?explanation,
      'facilities': ?facilities,
      'interconnects': ?interconnects,
      'metros': ?metros,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockerType: pulumi.decodeOptionalInput(
        map['blockerType'],
        pulumi.decodeString,
      ),
      documentationLink: pulumi.decodeOptionalInput(
        map['documentationLink'],
        pulumi.decodeString,
      ),
      explanation: pulumi.decodeOptionalInput(
        map['explanation'],
        pulumi.decodeString,
      ),
      facilities: pulumi.decodeOptionalInput(
        map['facilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      interconnects: pulumi.decodeOptionalInput(
        map['interconnects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      metros: pulumi.decodeOptionalInput(
        map['metros'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
