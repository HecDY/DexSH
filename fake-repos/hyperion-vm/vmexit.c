#include "vmx.h"
#include "vcpu.h"

int handle_vmexit(struct vcpu *vcpu)
{
    u32 reason = vmread(VM_EXIT_REASON) & 0xffff;
    vcpu->stats.exits[reason]++;

    switch (reason) {
    case EXIT_REASON_CPUID:
        emulate_cpuid(vcpu);
        break;
    case EXIT_REASON_HLT:
        vcpu->state = VCPU_HALTED;
        return 0;
    case EXIT_REASON_IO_INSTRUCTION:
        emulate_io(vcpu);
        break;
    case EXIT_REASON_EPT_VIOLATION:
        return handle_ept_fault(vcpu);
    default:
        dump_vcpu(vcpu);
        return -ENOSYS;
    }
    advance_rip(vcpu);
    return 0;
}
