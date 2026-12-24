// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional options to customize the fetching of the Helm chart.
class const FetchOpts({
  /// Verify certificates of HTTPS-enabled servers using this CA bundle.
  final pulumi.Input<String?>? caFile,

  /// Identify HTTPS client using this SSL certificate file.
  final pulumi.Input<String?>? certFile,

  /// Location to write the chart. If this and tardir are specified, tardir is appended to this (default ".").
  final pulumi.Input<String?>? destination,

  /// Use development versions, too. Equivalent to version '&gt;0.0.0-0'. If –version is set, this is ignored.
  final pulumi.Input<bool?>? devel,

  /// Location of your Helm config. Overrides $HELM_HOME (default "/Users/abc/.helm").
  final pulumi.Input<String?>? home,

  /// Identify HTTPS client using this SSL key file.
  final pulumi.Input<String?>? keyFile,

  /// Keyring containing public keys (default “/Users/abc/.gnupg/pubring.gpg”).
  final pulumi.Input<String?>? keyring,

  /// Chart repository password.
  final pulumi.Input<String?>? password,

  /// Fetch the provenance file, but don’t perform verification.
  final pulumi.Input<String?>? prov,

  /// Chart repository url where to locate the requested chart.
  final pulumi.Input<String?>? repo,

  /// If set to false, will leave the chart as a tarball after downloading.
  final pulumi.Input<bool?>? untar,

  /// If untar is specified, this flag specifies the name of the directory into which the chart is expanded (default ".").
  final pulumi.Input<String?>? untardir,

  /// Chart repository username.
  final pulumi.Input<String?>? username,

  /// Verify the package against its signature.
  final pulumi.Input<bool?>? verify,

  /// Specific version of a chart. Without this, the latest version is fetched.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caFile': ?caFile,
      'certFile': ?certFile,
      'destination': ?destination,
      'devel': ?devel,
      'home': ?home,
      'keyFile': ?keyFile,
      'keyring': ?keyring,
      'password': ?password,
      'prov': ?prov,
      'repo': ?repo,
      'untar': ?untar,
      'untardir': ?untardir,
      'username': ?username,
      'verify': ?verify,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caFile: pulumi.decodeOptionalInput(map['caFile'], pulumi.decodeString),
      certFile: pulumi.decodeOptionalInput(
        map['certFile'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      devel: pulumi.decodeOptionalInput(map['devel'], pulumi.decodeBool),
      home: pulumi.decodeOptionalInput(map['home'], pulumi.decodeString),
      keyFile: pulumi.decodeOptionalInput(map['keyFile'], pulumi.decodeString),
      keyring: pulumi.decodeOptionalInput(map['keyring'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      prov: pulumi.decodeOptionalInput(map['prov'], pulumi.decodeString),
      repo: pulumi.decodeOptionalInput(map['repo'], pulumi.decodeString),
      untar: pulumi.decodeOptionalInput(map['untar'], pulumi.decodeBool),
      untardir: pulumi.decodeOptionalInput(
        map['untardir'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
      verify: pulumi.decodeOptionalInput(map['verify'], pulumi.decodeBool),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
