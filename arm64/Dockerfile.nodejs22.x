FROM scratch

ADD 9ba5a6098613236e2c3812e4a4eec16dc8ea9ecfb21c30621752b89c1ecaffbc.tar.xz /
ADD 9fbb5b961274715038a29fbefb969bae9bbbedce7f491c65aba10ff213a80bcd.tar.xz /
ADD cc060b1dc9189c74bc1d2e21866b46bb9f809213dd13fdfea7b6b55c94f90b0b.tar.xz /
ADD dcc91435dc5f597bbfe8606fbac12f31ab4cd1207a9797fa7bb23b80a2ca2054.tar.xz /
ADD ee26953cdfd252fcdc50480556abdf42cdbc0c253af62df71d5fb41a43ae7a48.tar.xz /
ADD f8d0beaeeb623acc85c55242f9680d8e1dbefa6fd68b6da121b49e0d513f1e16.tar.xz /

ENV LANG=en_US.UTF-8
ENV TZ=:/etc/localtime
ENV PATH=/var/lang/bin:/usr/local/bin:/usr/bin/:/bin:/opt/bin
ENV LD_LIBRARY_PATH=/var/lang/lib:/lib64:/usr/lib64:/var/runtime:/var/runtime/lib:/var/task:/var/task/lib:/opt/lib
ENV LAMBDA_TASK_ROOT=/var/task
ENV LAMBDA_RUNTIME_DIR=/var/runtime

WORKDIR /var/task

ENTRYPOINT ["/lambda-entrypoint.sh"]
