// /init of the test VM: runs /test with the console as its stdio, prints
// its exit status, and powers the machine off.
#include <fcntl.h>
#include <stdio.h>
#include <sys/mount.h>
#include <sys/reboot.h>
#include <sys/stat.h>
#include <sys/wait.h>
#include <termios.h>
#include <unistd.h>

int main(void)
{
    mkdir("/dev", 0755);
    mount("devtmpfs", "/dev", "devtmpfs", 0, 0);
    int fd = open("/dev/console", O_RDWR);
    dup2(fd, 0); dup2(fd, 1); dup2(fd, 2);
    pid_t pid = fork();
    if (pid == 0) {
        execl("/test", "/test", (char *)0);
        _exit(127);
    }
    int status = 0;
    waitpid(pid, &status, 0);
    dprintf(1, "\n[objex exit %d]\n",
            WIFEXITED(status) ? WEXITSTATUS(status) : 128 + WTERMSIG(status));
    // Wait until the console has sent everything: powering off drops
    // what is still in its buffer.
    tcdrain(1);
    reboot(RB_POWER_OFF);
    return 0;
}
