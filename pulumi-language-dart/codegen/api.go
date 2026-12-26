package codegen

func GeneratedProgramStubFiles(pclSource map[string]string) ([]byte, []byte) {
	return generatedProgramStubFiles(pclSource)
}
func SanitizeDartIdentifier(value string) string { return sanitizeDartIdentifier(value) }
func ToDartPackageName(namespace, name string) string {
	return toDartPackageName(namespace, name)
}
