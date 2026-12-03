namespace OnlyCopilotFans.OCPFAPIsv3;

permissionset 90951 "OCPF - READ/WRITE"
{
    Assignable = true;
    Caption = 'Deprecated: use API ACCESS';
    // Deprecated in app 3.1.8. Kept so that existing user and security-group assignments keep
    // working after an upgrade; it now only includes OCPF - API ACCESS. Assign OCPF - API ACCESS
    // to new users. Despite its name, this set never limited reads or writes: OCPF permission
    // sets only grant Execute on the API pages, and writes depend on table permissions.
    // It will be removed in a future major version.

    IncludedPermissionSets = "OCPF - API ACCESS";
}
