FROM scratch

ADD 2725dc51ab00b9a814b248157d2f5f0e18e2089d89c01a2193446cb124b3cf05.tar.xz /
ADD 4090381d3e7a4eb13731a79146a161f874bba5996885d54dbf57eaae0382c3f9.tar.xz /
ADD 5a7a0b6cbb4a8173a09c7c372399808a455d76fdd698cc1e9e846c644637a256.tar.xz /
ADD 9aa38dbe181415c9bda7a438d20eb0653d83526812f3870ff7e514386d2d5eeb.tar.xz /
ADD b64872c8e52ffb74cb7fec2654c8c5e2d8700450b97ec88265f289790583f98b.tar.xz /
ADD f8d0beaeeb623acc85c55242f9680d8e1dbefa6fd68b6da121b49e0d513f1e16.tar.xz /

ENV LANG=en_US.UTF-8
ENV TZ=:/etc/localtime
ENV PATH=/var/lang/bin:/usr/local/bin:/usr/bin/:/bin:/opt/bin
ENV LD_LIBRARY_PATH=/var/lang/lib:/lib64:/usr/lib64:/var/runtime:/var/runtime/lib:/var/task:/var/task/lib:/opt/lib
ENV LAMBDA_TASK_ROOT=/var/task
ENV LAMBDA_RUNTIME_DIR=/var/runtime

WORKDIR /var/task

ENTRYPOINT ["/lambda-entrypoint.sh"]
