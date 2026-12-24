// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DnsRecordData({
  /// Algorithm.
  final pulumi.Input<double?>? algorithm,

  /// Altitude of location in meters.
  final pulumi.Input<double?>? altitude,

  /// Certificate.
  final pulumi.Input<String?>? certificate,

  /// Digest.
  final pulumi.Input<String?>? digest,

  /// Digest Type.
  final pulumi.Input<double?>? digestType,

  /// Fingerprint.
  final pulumi.Input<String?>? fingerprint,

  /// Flags for the CAA record.
  final pulumi.Input<dynamic>? flags,

  /// Key Tag.
  final pulumi.Input<double?>? keyTag,

  /// Degrees of latitude.
  final pulumi.Input<double?>? latDegrees,

  /// Latitude direction.
  /// Available values: "N", "S".
  final pulumi.Input<String?>? latDirection,

  /// Minutes of latitude.
  final pulumi.Input<double?>? latMinutes,

  /// Seconds of latitude.
  final pulumi.Input<double?>? latSeconds,

  /// Degrees of longitude.
  final pulumi.Input<double?>? longDegrees,

  /// Longitude direction.
  /// Available values: "E", "W".
  final pulumi.Input<String?>? longDirection,

  /// Minutes of longitude.
  final pulumi.Input<double?>? longMinutes,

  /// Seconds of longitude.
  final pulumi.Input<double?>? longSeconds,

  /// Matching Type.
  final pulumi.Input<double?>? matchingType,

  /// Order.
  final pulumi.Input<double?>? order,

  /// The port of the service.
  final pulumi.Input<double?>? port,

  /// Horizontal precision of location.
  final pulumi.Input<double?>? precisionHorz,

  /// Vertical precision of location.
  final pulumi.Input<double?>? precisionVert,

  /// Preference.
  final pulumi.Input<double?>? preference,

  /// Priority.
  ///
  /// Required for MX and URI records; ignored for other record types (but may still be returned by the API). Records with lower priorities are preferred. This field is to be deprecated in favor of the priority field within the data map.
  final pulumi.Input<double?>? priority,

  /// Protocol.
  final pulumi.Input<double?>? protocol,

  /// Public Key.
  final pulumi.Input<String?>? publicKey,

  /// Regex.
  final pulumi.Input<String?>? regex,

  /// Replacement.
  final pulumi.Input<String?>? replacement,

  /// Selector.
  final pulumi.Input<double?>? selector,

  /// Service.
  final pulumi.Input<String?>? service,

  /// Size of location in meters.
  final pulumi.Input<double?>? size,

  /// Name of the property controlled by this record (e.g.: issue, issuewild, iodef).
  final pulumi.Input<String?>? tag,

  /// Target.
  ///
  /// A valid hostname.
  ///
  /// The record content.
  final pulumi.Input<String?>? target,

  /// Record type.
  /// Available values: "A", "AAAA", "CNAME", "MX", "NS", "OPENPGPKEY", "PTR", "TXT", "CAA", "CERT", "DNSKEY", "DS", "HTTPS", "LOC", "NAPTR", "SMIMEA", "SRV", "SSHFP", "SVCB", "TLSA", "URI".
  final pulumi.Input<double?>? type,

  /// Usage.
  final pulumi.Input<double?>? usage,

  /// Value of the record. This field's semantics depend on the chosen tag.
  ///
  /// Value.
  final pulumi.Input<String?>? value,

  /// The record weight.
  final pulumi.Input<double?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': ?algorithm,
      'altitude': ?altitude,
      'certificate': ?certificate,
      'digest': ?digest,
      'digestType': ?digestType,
      'fingerprint': ?fingerprint,
      'flags': ?flags,
      'keyTag': ?keyTag,
      'latDegrees': ?latDegrees,
      'latDirection': ?latDirection,
      'latMinutes': ?latMinutes,
      'latSeconds': ?latSeconds,
      'longDegrees': ?longDegrees,
      'longDirection': ?longDirection,
      'longMinutes': ?longMinutes,
      'longSeconds': ?longSeconds,
      'matchingType': ?matchingType,
      'order': ?order,
      'port': ?port,
      'precisionHorz': ?precisionHorz,
      'precisionVert': ?precisionVert,
      'preference': ?preference,
      'priority': ?priority,
      'protocol': ?protocol,
      'publicKey': ?publicKey,
      'regex': ?regex,
      'replacement': ?replacement,
      'selector': ?selector,
      'service': ?service,
      'size': ?size,
      'tag': ?tag,
      'target': ?target,
      'type': ?type,
      'usage': ?usage,
      'value': ?value,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeOptionalInput(
        map['algorithm'],
        pulumi.decodeNumber,
      ),
      altitude: pulumi.decodeOptionalInput(
        map['altitude'],
        pulumi.decodeNumber,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      digest: pulumi.decodeOptionalInput(map['digest'], pulumi.decodeString),
      digestType: pulumi.decodeOptionalInput(
        map['digestType'],
        pulumi.decodeNumber,
      ),
      fingerprint: pulumi.decodeOptionalInput(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      flags: pulumi.decodeOptionalInput(map['flags'], (value) => value),
      keyTag: pulumi.decodeOptionalInput(map['keyTag'], pulumi.decodeNumber),
      latDegrees: pulumi.decodeOptionalInput(
        map['latDegrees'],
        pulumi.decodeNumber,
      ),
      latDirection: pulumi.decodeOptionalInput(
        map['latDirection'],
        pulumi.decodeString,
      ),
      latMinutes: pulumi.decodeOptionalInput(
        map['latMinutes'],
        pulumi.decodeNumber,
      ),
      latSeconds: pulumi.decodeOptionalInput(
        map['latSeconds'],
        pulumi.decodeNumber,
      ),
      longDegrees: pulumi.decodeOptionalInput(
        map['longDegrees'],
        pulumi.decodeNumber,
      ),
      longDirection: pulumi.decodeOptionalInput(
        map['longDirection'],
        pulumi.decodeString,
      ),
      longMinutes: pulumi.decodeOptionalInput(
        map['longMinutes'],
        pulumi.decodeNumber,
      ),
      longSeconds: pulumi.decodeOptionalInput(
        map['longSeconds'],
        pulumi.decodeNumber,
      ),
      matchingType: pulumi.decodeOptionalInput(
        map['matchingType'],
        pulumi.decodeNumber,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeNumber),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
      precisionHorz: pulumi.decodeOptionalInput(
        map['precisionHorz'],
        pulumi.decodeNumber,
      ),
      precisionVert: pulumi.decodeOptionalInput(
        map['precisionVert'],
        pulumi.decodeNumber,
      ),
      preference: pulumi.decodeOptionalInput(
        map['preference'],
        pulumi.decodeNumber,
      ),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeNumber,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeNumber,
      ),
      publicKey: pulumi.decodeOptionalInput(
        map['publicKey'],
        pulumi.decodeString,
      ),
      regex: pulumi.decodeOptionalInput(map['regex'], pulumi.decodeString),
      replacement: pulumi.decodeOptionalInput(
        map['replacement'],
        pulumi.decodeString,
      ),
      selector: pulumi.decodeOptionalInput(
        map['selector'],
        pulumi.decodeNumber,
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeNumber),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeNumber),
      usage: pulumi.decodeOptionalInput(map['usage'], pulumi.decodeNumber),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeNumber),
    );
  }
}
