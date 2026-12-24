// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ActiveDirectory resources.
class const ActiveDirectoryState({
  /// Domain user accounts to be added to the local Administrators group of the SMB service. Comma-separated list of domain users or groups. The Domain Admin group is automatically added when the service joins your domain as a hidden group.
  final pulumi.Input<List<String>?>? administrators,

  /// Enables AES-128 and AES-256 encryption for Kerberos-based communication with Active Directory.
  final pulumi.Input<bool?>? aesEncryption,

  /// Domain user/group accounts to be added to the Backup Operators group of the SMB service. The Backup Operators group allows members to backup and restore files regardless of whether they have read or write access to the files. Comma-separated list.
  final pulumi.Input<List<String>?>? backupOperators,

  /// Create time of the active directory. A timestamp in RFC3339 UTC "Zulu" format. Examples: "2023-06-22T09:13:01.617Z".
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// Comma separated list of DNS server IP addresses for the Active Directory domain.
  final pulumi.Input<String?>? dns,

  /// Fully qualified domain name for the Active Directory domain.
  final pulumi.Input<String?>? domain,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// If enabled, traffic between the SMB server to Domain Controller (DC) will be encrypted.
  final pulumi.Input<bool?>? encryptDcConnections,

  /// Hostname of the Active Directory server used as Kerberos Key Distribution Center. Only required for volumes using kerberized NFSv4.1
  final pulumi.Input<String?>? kdcHostname,

  /// IP address of the Active Directory server used as Kerberos Key Distribution Center.
  final pulumi.Input<String?>? kdcIp,

  /// Labels as key value pairs. Example: `{ "owner": "Bob", "department": "finance", "purpose": "testing" }`.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Specifies whether or not the LDAP traffic needs to be signed.
  final pulumi.Input<bool?>? ldapSigning,

  /// Name of the region for the policy to apply to.
  final pulumi.Input<String?>? location,

  /// The resource name of the Active Directory pool. Needs to be unique per location.
  final pulumi.Input<String?>? name,

  /// NetBIOS name prefix of the server to be created.
  /// A five-character random ID is generated automatically, for example, -6f9a, and appended to the prefix. The full UNC share path will have the following format:
  /// `\\NetBIOS_PREFIX-ABCD.DOMAIN_NAME\SHARE_NAME`
  final pulumi.Input<String?>? netBiosPrefix,

  /// Local UNIX users on clients without valid user information in Active Directory are blocked from access to LDAP enabled volumes.
  /// This option can be used to temporarily switch such volumes to AUTH_SYS authentication (user ID + 1-16 groups).
  final pulumi.Input<bool?>? nfsUsersWithLdap,

  /// Name of the Organizational Unit where you intend to create the computer account for NetApp Volumes.
  /// Defaults to `CN=Computers` if left empty.
  final pulumi.Input<String?>? organizationalUnit,

  /// Password for specified username. Note - Manual changes done to the password will not be detected. Terraform will not re-apply the password, unless you use a new password in Terraform.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? password,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Domain accounts that require elevated privileges such as `SeSecurityPrivilege` to manage security logs. Comma-separated list.
  final pulumi.Input<List<String>?>? securityOperators,

  /// Specifies an Active Directory site to manage domain controller selection.
  /// Use when Active Directory domain controllers in multiple regions are configured. Defaults to `Default-First-Site-Name` if left empty.
  final pulumi.Input<String?>? site,

  /// The state of the Active Directory policy (not the Active Directory itself).
  final pulumi.Input<String?>? state,

  /// The state details of the Active Directory.
  final pulumi.Input<String?>? stateDetails,

  /// Username for the Active Directory account with permissions to create the compute account within the specified organizational unit.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrators': ?administrators,
      'aesEncryption': ?aesEncryption,
      'backupOperators': ?backupOperators,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'dns': ?dns,
      'domain': ?domain,
      'effectiveLabels': ?effectiveLabels,
      'encryptDcConnections': ?encryptDcConnections,
      'kdcHostname': ?kdcHostname,
      'kdcIp': ?kdcIp,
      'labels': ?labels,
      'ldapSigning': ?ldapSigning,
      'location': ?location,
      'name': ?name,
      'netBiosPrefix': ?netBiosPrefix,
      'nfsUsersWithLdap': ?nfsUsersWithLdap,
      'organizationalUnit': ?organizationalUnit,
      'password': ?password,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'securityOperators': ?securityOperators,
      'site': ?site,
      'state': ?state,
      'stateDetails': ?stateDetails,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administrators: pulumi.decodeOptionalInput(
        map['administrators'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      aesEncryption: pulumi.decodeOptionalInput(
        map['aesEncryption'],
        pulumi.decodeBool,
      ),
      backupOperators: pulumi.decodeOptionalInput(
        map['backupOperators'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dns: pulumi.decodeOptionalInput(map['dns'], pulumi.decodeString),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      encryptDcConnections: pulumi.decodeOptionalInput(
        map['encryptDcConnections'],
        pulumi.decodeBool,
      ),
      kdcHostname: pulumi.decodeOptionalInput(
        map['kdcHostname'],
        pulumi.decodeString,
      ),
      kdcIp: pulumi.decodeOptionalInput(map['kdcIp'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ldapSigning: pulumi.decodeOptionalInput(
        map['ldapSigning'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      netBiosPrefix: pulumi.decodeOptionalInput(
        map['netBiosPrefix'],
        pulumi.decodeString,
      ),
      nfsUsersWithLdap: pulumi.decodeOptionalInput(
        map['nfsUsersWithLdap'],
        pulumi.decodeBool,
      ),
      organizationalUnit: pulumi.decodeOptionalInput(
        map['organizationalUnit'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      securityOperators: pulumi.decodeOptionalInput(
        map['securityOperators'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      site: pulumi.decodeOptionalInput(map['site'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      stateDetails: pulumi.decodeOptionalInput(
        map['stateDetails'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
