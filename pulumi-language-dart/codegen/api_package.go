package codegen

func GeneratedSDKPackageVersion(upstreamVersion, override, suffix string) string {
	return generatedSDKPackageVersion(upstreamVersion, override, suffix)
}
func BuildGeneratedPubspec(packageName string, localDependencies map[string]string, schemaDependencies map[string]interface{}, pulumiDependency interface{}) PubSpec {
	return buildGeneratedPubspec(packageName, localDependencies, schemaDependencies, pulumiDependency)
}
func ApplyPackageMetadataToPubspec(pubspec *PubSpec, spec *PackageSchema) {
	applyPackageMetadataToPubspec(pubspec, spec)
}
func SafeOutputPath(rootDir, relativePath string) (string, error) {
	return safeOutputPath(rootDir, relativePath)
}
func GeneratedPackageExampleStack(packageName string) []byte {
	return generatedPackageExampleStack(packageName)
}
func GeneratedPackageExampleEntrypoint(packageName string) []byte {
	return generatedPackageExampleEntrypoint(packageName)
}
func GeneratedPackageProject(packageName string) []byte {
	return generatedPackageProject(packageName)
}
func GeneratedPackageReadme(spec *PackageSchema, packageName, packagePath, gitURL, gitRef string) []byte {
	return generatedPackageReadme(spec, packageName, packagePath, gitURL, gitRef)
}
func GeneratedPackageChangelog(version string) []byte { return generatedPackageChangelog(version) }
func GeneratedPackageAnalysisOptions() []byte         { return generatedPackageAnalysisOptions() }
func GeneratedPackageLicense(spdxID string) []byte    { return generatedPackageLicense(spdxID) }
func GeneratedPulumiPluginJSON(spec *PackageSchema) []byte {
	return generatedPulumiPluginJSON(spec)
}
