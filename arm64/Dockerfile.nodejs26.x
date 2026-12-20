FROM scratch

ADD 0ceb005b278079a90c459a3d030e0211b73f6c620cc865ac475a75b8fd19d07a.tar.xz /
ADD 49af149aaa53aa54753096e5361ab3b1a6c0b6ee510826faf01336ba69daceb3.tar.xz /
ADD a0bb642bce8a0edc1149ccde2238efb42a0c833f923521865cecc743eb76f68a.tar.xz /
ADD d143f5efcca6cd6a08ed6a911a02afdb4254cc0639782463fbd6c38d67a7e048.tar.xz /
ADD f8d0beaeeb623acc85c55242f9680d8e1dbefa6fd68b6da121b49e0d513f1e16.tar.xz /
ADD fc7c1c820c883164d3a9686e06ec7ab84ec5a4fb4c36cd902ae9144e2ed901bc.tar.xz /

ENV LANG=en_US.UTF-8
ENV TZ=:/etc/localtime
ENV PATH=/var/lang/bin:/usr/local/bin:/usr/bin/:/bin:/opt/bin
ENV LD_LIBRARY_PATH=/var/lang/lib:/lib64:/usr/lib64:/var/runtime:/var/runtime/lib:/var/task:/var/task/lib:/opt/lib
ENV LAMBDA_TASK_ROOT=/var/task
ENV LAMBDA_RUNTIME_DIR=/var/runtime

WORKDIR /var/task

ENTRYPOINT ["/lambda-entrypoint.sh"]
