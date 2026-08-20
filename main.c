#define F_CPU 16000000UL

#include <avr/io.h>
#include <avr/interrupt.h>
#include <avr/pgmspace.h>
#include "usb.h"

int main(void)
{
    usb_init_device();

    while (1)
    {
    }
}
