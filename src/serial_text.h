#ifndef QB_SERIAL_TEXT_H
#define QB_SERIAL_TEXT_H

#include "qbmove_communications.h"

int exchangeSerialText(comm_settings *settings, const char *request, size_t request_size,
                       char *buffer, size_t capacity, int first_read_attempts);

#endif
