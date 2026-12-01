---
# Leave the homepage title empty to use the site title
title: ''
date: 2022-10-24
type: landing

sections:
  - block: resume-biography-3
    id: about
    content:
      # A file name within `data/authors/`
      username: me
      headings:
        about: Biography
    design:
      name:
        size: md
      avatar:
        size: medium
        shape: circle
  - block: portfolio
    id: projects
    content:
      title: Projects
      filters:
        folders:
          - project
      sort_by: weight
      sort_ascending: true
      default_button_index: 0
      buttons:
        - name: All
          tag: '*'
        - name: Oceanography
          tag: oceanography
        - name: Ice
          tag: ice
        - name: Code
          tag: code
      archive:
        enable: false
    design:
      columns: 2
      fallback_icon: globe-americas
  - block: gallery
    id: gallery
    content:
      title: Gallery
      album: media/albums/misc
    design:
      # The gallery component crashes if `design` is omitted
      layout: grid
      columns: 3
  - block: collection
    id: publications
    content:
      title: Recent Publications
      text: |-
        > [!NOTE]
        > Browse the [full list of publications](./publication/).
      filters:
        folders:
          - publication
        exclude_featured: true
    design:
      view: citation
  - block: contact-info
    id: contact
    content:
      title: Contact
      connect_title: Get in touch
      email: jesse.cusack@oregonstate.edu
      address:
        lines:
          - College of Earth, Ocean, and Atmospheric Sciences
          - Oregon State University
          - Corvallis, OR, United States
      map_url: https://www.openstreetmap.org/?mlat=44.568221&mlon=-123.281027#map=17/44.568221/-123.281027
---
