// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDnsRecordData({
  /// Algorithm.
  required final pulumi.Input<double> algorithm,

  /// Altitude of location in meters.
  required final pulumi.Input<double> altitude,

  /// Certificate.
  required final pulumi.Input<String> certificate,

  /// Digest.
  required final pulumi.Input<String> digest,

  /// Digest Type.
  required final pulumi.Input<double> digestType,

  /// Fingerprint.
  required final pulumi.Input<String> fingerprint,

  /// Flags for the CAA record.
  required final pulumi.Input<dynamic> flags,

  /// Key Tag.
  required final pulumi.Input<double> keyTag,

  /// Degrees of latitude.
  required final pulumi.Input<double> latDegrees,

  /// Latitude direction.
  /// Available values: "N", "S".
  required final pulumi.Input<String> latDirection,

  /// Minutes of latitude.
  required final pulumi.Input<double> latMinutes,

  /// Seconds of latitude.
  required final pulumi.Input<double> latSeconds,

  /// Degrees of longitude.
  required final pulumi.Input<double> longDegrees,

  /// Longitude direction.
  /// Available values: "E", "W".
  required final pulumi.Input<String> longDirection,

  /// Minutes of longitude.
  required final pulumi.Input<double> longMinutes,

  /// Seconds of longitude.
  required final pulumi.Input<double> longSeconds,

  /// Matching Type.
  required final pulumi.Input<double> matchingType,

  /// Order.
  required final pulumi.Input<double> order,

  /// The port of the service.
  required final pulumi.Input<double> port,

  /// Horizontal precision of location.
  required final pulumi.Input<double> precisionHorz,

  /// Vertical precision of location.
  required final pulumi.Input<double> precisionVert,

  /// Preference.
  required final pulumi.Input<double> preference,

  /// Required for MX and URI records; ignored for other record types (but may still be returned by the API). Records with lower priorities are preferred. This field is to be deprecated in favor of the priority field within the data map.
  required final pulumi.Input<double> priority,

  /// Protocol.
  required final pulumi.Input<double> protocol,

  /// Public Key.
  required final pulumi.Input<String> publicKey,

  /// Regex.
  required final pulumi.Input<String> regex,

  /// Replacement.
  required final pulumi.Input<String> replacement,

  /// Selector.
  required final pulumi.Input<double> selector,

  /// Service.
  required final pulumi.Input<String> service,

  /// Size of location in meters.
  required final pulumi.Input<double> size,

  /// Name of the property controlled by this record (e.g.: issue, issuewild, iodef).
  required final pulumi.Input<String> tag,

  /// A valid mail server hostname, or "." for a NULL MX record.
  required final pulumi.Input<String> target,

  /// Type.
  required final pulumi.Input<double> type,

  /// Usage.
  required final pulumi.Input<double> usage,

  /// Value of the record. This field's semantics depend on the chosen tag.
  ///
  /// Value.
  required final pulumi.Input<String> value,

  /// The record weight.
  required final pulumi.Input<double> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': algorithm,
      'altitude': altitude,
      'certificate': certificate,
      'digest': digest,
      'digestType': digestType,
      'fingerprint': fingerprint,
      'flags': flags,
      'keyTag': keyTag,
      'latDegrees': latDegrees,
      'latDirection': latDirection,
      'latMinutes': latMinutes,
      'latSeconds': latSeconds,
      'longDegrees': longDegrees,
      'longDirection': longDirection,
      'longMinutes': longMinutes,
      'longSeconds': longSeconds,
      'matchingType': matchingType,
      'order': order,
      'port': port,
      'precisionHorz': precisionHorz,
      'precisionVert': precisionVert,
      'preference': preference,
      'priority': priority,
      'protocol': protocol,
      'publicKey': publicKey,
      'regex': regex,
      'replacement': replacement,
      'selector': selector,
      'service': service,
      'size': size,
      'tag': tag,
      'target': target,
      'type': type,
      'usage': usage,
      'value': value,
      'weight': weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], pulumi.decodeNumber),
      altitude: pulumi.decodeInput(map['altitude'], pulumi.decodeNumber),
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      digest: pulumi.decodeInput(map['digest'], pulumi.decodeString),
      digestType: pulumi.decodeInput(map['digestType'], pulumi.decodeNumber),
      fingerprint: pulumi.decodeInput(map['fingerprint'], pulumi.decodeString),
      flags: pulumi.decodeInput(map['flags'], (value) => value),
      keyTag: pulumi.decodeInput(map['keyTag'], pulumi.decodeNumber),
      latDegrees: pulumi.decodeInput(map['latDegrees'], pulumi.decodeNumber),
      latDirection: pulumi.decodeInput(
        map['latDirection'],
        pulumi.decodeString,
      ),
      latMinutes: pulumi.decodeInput(map['latMinutes'], pulumi.decodeNumber),
      latSeconds: pulumi.decodeInput(map['latSeconds'], pulumi.decodeNumber),
      longDegrees: pulumi.decodeInput(map['longDegrees'], pulumi.decodeNumber),
      longDirection: pulumi.decodeInput(
        map['longDirection'],
        pulumi.decodeString,
      ),
      longMinutes: pulumi.decodeInput(map['longMinutes'], pulumi.decodeNumber),
      longSeconds: pulumi.decodeInput(map['longSeconds'], pulumi.decodeNumber),
      matchingType: pulumi.decodeInput(
        map['matchingType'],
        pulumi.decodeNumber,
      ),
      order: pulumi.decodeInput(map['order'], pulumi.decodeNumber),
      port: pulumi.decodeInput(map['port'], pulumi.decodeNumber),
      precisionHorz: pulumi.decodeInput(
        map['precisionHorz'],
        pulumi.decodeNumber,
      ),
      precisionVert: pulumi.decodeInput(
        map['precisionVert'],
        pulumi.decodeNumber,
      ),
      preference: pulumi.decodeInput(map['preference'], pulumi.decodeNumber),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeNumber),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeNumber),
      publicKey: pulumi.decodeInput(map['publicKey'], pulumi.decodeString),
      regex: pulumi.decodeInput(map['regex'], pulumi.decodeString),
      replacement: pulumi.decodeInput(map['replacement'], pulumi.decodeString),
      selector: pulumi.decodeInput(map['selector'], pulumi.decodeNumber),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeNumber),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeNumber),
      usage: pulumi.decodeInput(map['usage'], pulumi.decodeNumber),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeNumber),
    );
  }
}
