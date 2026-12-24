// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiIndexEndpointDeployedIndexDeployedIndexAuthConfigAuthProvider({
  /// A list of allowed JWT issuers. Each entry must be a valid Google service account, in the following format: service-account-name@project-id.iam.gserviceaccount.com
  final pulumi.Input<List<String>?>? allowedIssuers,

  /// The list of JWT audiences. that are allowed to access. A JWT containing any of these audiences will be accepted.
  final pulumi.Input<List<String>?>? audiences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedIssuers': ?allowedIssuers,
      'audiences': ?audiences,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedIssuers: pulumi.decodeOptionalInput(
        map['allowedIssuers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      audiences: pulumi.decodeOptionalInput(
        map['audiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
