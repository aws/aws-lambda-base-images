FROM scratch

ADD 27c02c66a884ec015c52b43a051d11854a77a8db9e98e7e9f46619e42d7403df.tar.xz /
ADD 281a4f47bb704691c5b0323b88b218f5dd5dd428176f849377267969dcf58e86.tar.xz /
ADD 8439b05f79c87384c07a655d50152a0a89845e3dde2ad8d1c848332daf39586d.tar.xz /
ADD f8d0beaeeb623acc85c55242f9680d8e1dbefa6fd68b6da121b49e0d513f1e16.tar.xz /
ADD fbb041c9621b227ca8d4f721bbfe6f8c8a322033ec9af28832eba66cf575d149.tar.xz /
ADD fe1c5e1687c11fc8bcf8a804bc906360be48160c02494e720098039b7191496c.tar.xz /

ENV LANG=en_US.UTF-8
ENV TZ=:/etc/localtime
ENV PATH=/var/lang/bin:/usr/local/bin:/usr/bin/:/bin:/opt/bin
ENV LD_LIBRARY_PATH=/var/lang/lib:/lib64:/usr/lib64:/var/runtime:/var/runtime/lib:/var/task:/var/task/lib:/opt/lib
ENV LAMBDA_TASK_ROOT=/var/task
ENV LAMBDA_RUNTIME_DIR=/var/runtime

WORKDIR /var/task

ENTRYPOINT ["/lambda-entrypoint.sh"]
