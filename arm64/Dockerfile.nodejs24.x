FROM scratch

ADD 30e83105c42c6cf5d1d7b2e4de6181c0be8ae379d968c36b4fd35559e86e2f8b.tar.xz /
ADD 3dc66b23ef4fe71f173cf65ceedc3eea8e9e3d04913002b5ee82ecbd2b1dd928.tar.xz /
ADD 88d7d7abb8d810032c4fede6f02a26b06dd451666849691f76ebbe9be12796ff.tar.xz /
ADD bff3e83cf9891d49666a767103a501f565ffadda851483c4c3eeb97cf14f38d2.tar.xz /
ADD ec545990d1f262fe54db13cab802477b56ecc8878e7e87d56101903f6f20a794.tar.xz /
ADD f8d0beaeeb623acc85c55242f9680d8e1dbefa6fd68b6da121b49e0d513f1e16.tar.xz /

ENV LANG=en_US.UTF-8
ENV TZ=:/etc/localtime
ENV PATH=/var/lang/bin:/usr/local/bin:/usr/bin/:/bin:/opt/bin
ENV LD_LIBRARY_PATH=/var/lang/lib:/lib64:/usr/lib64:/var/runtime:/var/runtime/lib:/var/task:/var/task/lib:/opt/lib
ENV LAMBDA_TASK_ROOT=/var/task
ENV LAMBDA_RUNTIME_DIR=/var/runtime

WORKDIR /var/task

ENTRYPOINT ["/lambda-entrypoint.sh"]
