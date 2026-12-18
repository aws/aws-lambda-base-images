FROM scratch

ADD 4090381d3e7a4eb13731a79146a161f874bba5996885d54dbf57eaae0382c3f9.tar.xz /
ADD 5a7a0b6cbb4a8173a09c7c372399808a455d76fdd698cc1e9e846c644637a256.tar.xz /
ADD 7bdc946901d1840e4ecc1dc43fe2a704f8c2f0b886b7dea733caed925bbec582.tar.xz /
ADD 9aa38dbe181415c9bda7a438d20eb0653d83526812f3870ff7e514386d2d5eeb.tar.xz /
ADD c3b9b3e76fbf71fbbe3562695c1afdc7e650ab0b95539725616e7c925b96bb1c.tar.xz /
ADD f8d0beaeeb623acc85c55242f9680d8e1dbefa6fd68b6da121b49e0d513f1e16.tar.xz /

ENV LANG=en_US.UTF-8
ENV TZ=:/etc/localtime
ENV PATH=/var/lang/bin:/usr/local/bin:/usr/bin/:/bin:/opt/bin
ENV LD_LIBRARY_PATH=/var/lang/lib:/lib64:/usr/lib64:/var/runtime:/var/runtime/lib:/var/task:/var/task/lib:/opt/lib
ENV LAMBDA_TASK_ROOT=/var/task
ENV LAMBDA_RUNTIME_DIR=/var/runtime

WORKDIR /var/task

ENTRYPOINT ["/lambda-entrypoint.sh"]
