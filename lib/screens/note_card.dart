import 'package:flutter/material.dart';


class NoteCard extends StatefulWidget {
 final Map<String, dynamic> note;
  final Function onDelete;
  final Function onTab;
  final List<Color> noteColors;

  

  const NoteCard({
    super.key,
    required this.note,
    required this.onDelete,
    required this.onTab,
    required this.noteColors,
  });

  @override
  State<NoteCard> createState() => _NoteCardState();
}

class _NoteCardState extends State<NoteCard> {
  @override
  Widget build(BuildContext context) {
 final colorIndex = widget.note['color'] as int;

    return GestureDetector(
      onTap: () => widget.onTab(),
      child: Container(
        padding: const EdgeInsets.all(16), 
        decoration: BoxDecoration(
          color: widget.noteColors[colorIndex],
          borderRadius: BorderRadius.circular(20),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
            widget.note['date'],
              style: TextStyle(color: Colors.black54, fontSize: 12),
            ),

            const SizedBox(height: 8),

            Text(
             widget.note['title'],
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.black87,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 8),

            Expanded(
              child: Text(
               widget.note['description'],
                style: TextStyle(color: Colors.black54, height: 1.5),
                overflow: TextOverflow.fade,
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.delete_outline,
                    color: Colors.black54,
                    size: 20,
                  ),

                  onPressed: () =>{widget.onDelete(),            
} ,
                ),
              ],
            ),
          ],
        ),
      ),
    );  }
}
