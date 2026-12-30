''
  echo "=== vfio-native: runtime CPUID passthrough on pinned vCPUs ==="

  # why: Linux 7.4 added the pml parameter under the anchor of 0006's first hunk, so the vendored patch fits only a kernel without it
  if grep -qxF 'module_param(pml, bool, 0444);' arch/x86/kvm/svm/svm.c; then
    fitted=${../vendor/vfio-native/EXPERIMENTAL-0006-runtime-cpuid-passthrough-linux-7.4.patch}
  else
    fitted=${../vendor/vfio-native/EXPERIMENTAL-0006-runtime-cpuid-passthrough.patch}
  fi
  if ! patch -p1 -F0 --no-backup-if-mismatch -i "$fitted"; then
    _stealth_die "EXPERIMENTAL-0006 does not apply with zero fuzz to this kernel; port it from vendor/vfio-native"
  fi
  landed arch/x86/kvm/svm/svm.c 'module_param(cpuid_passthrough, bool, 0644);' \
    "svm.c: kvm_amd.cpuid_passthrough switches CPUID passthrough at runtime"
''
