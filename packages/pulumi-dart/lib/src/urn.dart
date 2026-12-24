/// Parsed components of a Pulumi URN.
final class const ParsedUrn({
  /// Logical resource name (tail after type section).
  required final String urnName,

  /// Full `pkg:module:type` token.
  required final String typ,

  /// Package segment.
  required final String pkgName,

  /// Module segment.
  required final String modName,

  /// Type segment.
  required final String typName,
});

/// Parses a Pulumi URN into package/module/type/name components.
///
/// ## Example
/// ```dart
/// final p = parseUrn('urn:pulumi:dev::proj::aws:s3/bucket:Bucket::logs');
/// // p.pkgName == 'aws'
/// // p.modName == 's3/bucket'
/// // p.typName == 'Bucket'
/// // p.urnName == 'logs'
/// ```
ParsedUrn parseUrn(String urn) {
  final parts = urn.split('::');
  if (parts.length < 3) {
    throw FormatException(
      "Invalid URN '$urn': expected at least stack/project/type sections.",
    );
  }

  // Child resource URNs qualify the leaf type with each parent type using `$`.
  // Resource construction and package lookup operate on the leaf type.
  final typ = parts[2].split(r'$').last;
  final typeParts = typ.split(':');
  if (typeParts.length != 3) {
    throw FormatException(
      "Invalid URN '$urn': expected type in 'pkg:module:type' format.",
    );
  }

  final urnName = parts.length > 3 ? parts.sublist(3).join('::') : '';

  return ParsedUrn(
    urnName: urnName,
    typ: typ,
    pkgName: typeParts[0],
    modName: typeParts[1],
    typName: typeParts[2],
  );
}
