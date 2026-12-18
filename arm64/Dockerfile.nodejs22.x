FROM scratch

ADD 1b7628fe71891dcefc6cf4e0c8715bf8124928479b2f9519fa960b8d7684ea36.tar.xz /
ADD 32a128367a9ec894e354f31c6b99c87cd3bfd2a0ac5e1d57336f2c97d71fca29.tar.xz /
ADD 3b99a698d616238e94877dd7ae6b6ba15808b48fdc81b3df2484d1bedd70e867.tar.xz /
ADD 6694fa36f3cd1d2ab1e8c52c88040962b2171585c3f5ed342f825adb70be4cc6.tar.xz /
ADD 69dc9be6bfce6c23e4bdf40018c9194e88c6fa07fff3d6114148b1df7aa0a552.tar.xz /
ADD f8d0beaeeb623acc85c55242f9680d8e1dbefa6fd68b6da121b49e0d513f1e16.tar.xz /

ENV LANG=en_US.UTF-8
ENV TZ=:/etc/localtime
ENV PATH=/var/lang/bin:/usr/local/bin:/usr/bin/:/bin:/opt/bin
ENV LD_LIBRARY_PATH=/var/lang/lib:/lib64:/usr/lib64:/var/runtime:/var/runtime/lib:/var/task:/var/task/lib:/opt/lib
ENV LAMBDA_TASK_ROOT=/var/task
ENV LAMBDA_RUNTIME_DIR=/var/runtime

WORKDIR /var/task

ENTRYPOINT ["/lambda-entrypoint.sh"]
